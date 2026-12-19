package com.android.wm.shell.pip;

import android.app.PictureInPictureParams;
import android.content.ComponentName;
import android.content.pm.ActivityInfo;
import android.graphics.Rect;
import android.os.Binder;
import android.os.Parcel;
import android.view.SurfaceControl;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends Binder implements d {
    public c() {
        attachInterface(this, "com.android.wm.shell.pip.IPip");
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.pip.IPip");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.pip.IPip");
            return true;
        }
        switch (i6) {
            case 2:
                ComponentName componentName = (ComponentName) parcel.readTypedObject(ComponentName.CREATOR);
                ActivityInfo activityInfo = (ActivityInfo) parcel.readTypedObject(ActivityInfo.CREATOR);
                PictureInPictureParams pictureInPictureParams = (PictureInPictureParams) parcel.readTypedObject(PictureInPictureParams.CREATOR);
                int i11 = parcel.readInt();
                Rect rect = (Rect) parcel.readTypedObject(Rect.CREATOR);
                parcel.enforceNoDataAvail();
                Rect rectM = ((s8.d) this).m(componentName, activityInfo, pictureInPictureParams, i11, rect);
                parcel2.writeNoException();
                parcel2.writeTypedObject(rectM, 1);
                return true;
            case 3:
                int i12 = parcel.readInt();
                ComponentName componentName2 = (ComponentName) parcel.readTypedObject(ComponentName.CREATOR);
                Rect rect2 = (Rect) parcel.readTypedObject(Rect.CREATOR);
                SurfaceControl surfaceControl = (SurfaceControl) parcel.readTypedObject(SurfaceControl.CREATOR);
                parcel.enforceNoDataAvail();
                ((s8.d) this).B(i12, componentName2, rect2, surfaceControl);
                return true;
            case 4:
                int i13 = parcel.readInt();
                ComponentName componentName3 = (ComponentName) parcel.readTypedObject(ComponentName.CREATOR);
                parcel.enforceNoDataAvail();
                ((s8.d) this).Q(i13, componentName3);
                return true;
            case 5:
                g gVarAsInterface = f.asInterface(parcel.readStrongBinder());
                parcel.enforceNoDataAvail();
                ((s8.d) this).b(gVarAsInterface);
                return true;
            case 6:
                boolean z2 = parcel.readBoolean();
                int i14 = parcel.readInt();
                parcel.enforceNoDataAvail();
                ((s8.d) this).I(i14, z2);
                return true;
            case 7:
                ((s8.d) this).C();
                return true;
            case 8:
                boolean z3 = parcel.readBoolean();
                int i15 = parcel.readInt();
                parcel.enforceNoDataAvail();
                ((s8.d) this).a(i15, z3);
                return true;
            case 9:
                int i16 = parcel.readInt();
                parcel.enforceNoDataAvail();
                ((s8.d) this).H(i16);
                return true;
            default:
                return super.onTransact(i6, parcel, parcel2, i10);
        }
    }
}

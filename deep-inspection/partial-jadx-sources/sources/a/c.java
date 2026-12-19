package a;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.media.m;
import u0.e;
import u0.f;
import u0.g;

/* JADX INFO: loaded from: classes.dex */
public class c implements Parcelable {
    public static final Parcelable.Creator<c> CREATOR = new m(4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f16e;

    public c(Parcel parcel) {
        g eVar;
        IBinder strongBinder = parcel.readStrongBinder();
        int i6 = f.f23484e;
        if (strongBinder == null) {
            eVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("androidx.core.os.IResultReceiver");
            eVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof g)) ? new e(strongBinder) : (g) iInterfaceQueryLocalInterface;
        }
        this.f16e = eVar;
    }

    public void a(int i6, Bundle bundle) {
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        synchronized (this) {
            if (this.f16e == null) {
                this.f16e = new a(this);
            }
            parcel.writeStrongBinder(this.f16e.asBinder());
        }
    }
}

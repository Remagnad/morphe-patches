package v5;

import android.os.Parcel;
import t5.g;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends a6.a implements a {
    public b() {
        super("com.google.android.gms.common.internal.ICertData");
    }

    @Override // a6.a
    public final boolean Y(int i6, Parcel parcel) {
        if (i6 == 1) {
            y5.a aVar = new y5.a(((g) this).Z());
            parcel.writeNoException();
            int i10 = a6.b.f157a;
            parcel.writeStrongBinder(aVar);
        } else {
            if (i6 != 2) {
                return false;
            }
            parcel.writeNoException();
            parcel.writeInt(((g) this).f22771e);
        }
        return true;
    }
}

package f7;

import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f10391h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f10392i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Bundle f10393j;

    public /* synthetic */ e(f fVar, String str, Bundle bundle, int i6) {
        this.f10390e = i6;
        this.f10391h = fVar;
        this.f10392i = str;
        this.f10393j = bundle;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f10390e;
        f fVar = this.f10391h;
        Bundle bundle = this.f10393j;
        String str = this.f10392i;
        switch (i6) {
            case 0:
                fVar.getClass();
                j7.a aVar = f.f10394d;
                try {
                    e7.c cVarA = i.a(fVar.f10397a, fVar.f10399c, TimeUnit.MILLISECONDS);
                    if (cVarA == null) {
                        aVar.c("BindBack failed since service reference is null. Are the permissions valid?");
                        return;
                    }
                    e7.a aVar2 = (e7.a) cVarA;
                    Parcel parcelObtain = Parcel.obtain();
                    try {
                        parcelObtain.writeInterfaceToken("com.google.android.setupcompat.ISetupCompatService");
                        parcelObtain.writeString(str);
                        if (bundle != null) {
                            parcelObtain.writeInt(1);
                            bundle.writeToParcel(parcelObtain, 0);
                        } else {
                            parcelObtain.writeInt(0);
                        }
                        if (!aVar2.f9232e.transact(1, parcelObtain, null, 1)) {
                            int i10 = e7.b.f9233e;
                            break;
                        }
                        return;
                    } finally {
                        parcelObtain.recycle();
                    }
                } catch (RemoteException | InterruptedException | TimeoutException e3) {
                    aVar.b(String.format("Exception occurred while %s trying bind back to SetupWizard.", str), e3);
                    return;
                }
            default:
                fVar.getClass();
                j7.a aVar3 = f.f10394d;
                try {
                    e7.c cVarA2 = i.a(fVar.f10397a, fVar.f10399c, TimeUnit.MILLISECONDS);
                    if (cVarA2 == null) {
                        aVar3.c("Report focusChange failed since service reference is null. Are the permission valid?");
                        return;
                    }
                    e7.a aVar4 = (e7.a) cVarA2;
                    Parcel parcelObtain2 = Parcel.obtain();
                    try {
                        parcelObtain2.writeInterfaceToken("com.google.android.setupcompat.ISetupCompatService");
                        if (bundle != null) {
                            parcelObtain2.writeInt(1);
                            bundle.writeToParcel(parcelObtain2, 0);
                        } else {
                            parcelObtain2.writeInt(0);
                        }
                        if (!aVar4.f9232e.transact(3, parcelObtain2, null, 1)) {
                            int i11 = e7.b.f9233e;
                            break;
                        }
                        return;
                    } finally {
                        parcelObtain2.recycle();
                    }
                } catch (RemoteException | InterruptedException | UnsupportedOperationException | TimeoutException e10) {
                    aVar3.b(String.format("Exception occurred while %s trying report windowFocusChange to SetupWizard.", str), e10);
                    return;
                }
        }
    }
}

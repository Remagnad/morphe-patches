package t2;

import android.content.ComponentName;
import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;
import android.view.View;
import androidx.preference.PreferenceFragmentCompat;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.EdgeScreenSettingsMainFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.HandleSettingFragment;
import f7.i;
import gi.k;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22721e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f22722h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f22723i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f22724j;

    public /* synthetic */ a(PreferenceFragmentCompat preferenceFragmentCompat, String str, int i6, int i10) {
        this.f22721e = i10;
        this.f22723i = preferenceFragmentCompat;
        this.f22724j = str;
        this.f22722h = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        t2 t2VarFindViewHolderForAdapterPosition;
        t2 t2VarFindViewHolderForAdapterPosition2;
        int i6 = this.f22721e;
        Object obj = this.f22724j;
        int i10 = this.f22722h;
        Object obj2 = this.f22723i;
        switch (i6) {
            case 0:
                ((b) obj2).f22725a.b(i10, obj);
                return;
            case 1:
                f7.f fVar = (f7.f) obj2;
                Bundle bundle = (Bundle) obj;
                j7.a aVar = f7.f.f10394d;
                fVar.getClass();
                j7.a aVar2 = f7.f.f10394d;
                try {
                    e7.c cVarA = i.a(fVar.f10397a, fVar.f10399c, TimeUnit.MILLISECONDS);
                    if (cVarA == null) {
                        aVar2.c("logMetric failed since service reference is null. Are the permissions valid?");
                        return;
                    }
                    Bundle bundle2 = Bundle.EMPTY;
                    e7.a aVar3 = (e7.a) cVarA;
                    Parcel parcelObtain = Parcel.obtain();
                    try {
                        parcelObtain.writeInterfaceToken("com.google.android.setupcompat.ISetupCompatService");
                        parcelObtain.writeInt(i10);
                        if (bundle != null) {
                            parcelObtain.writeInt(1);
                            bundle.writeToParcel(parcelObtain, 0);
                        } else {
                            parcelObtain.writeInt(0);
                        }
                        if (bundle2 != null) {
                            parcelObtain.writeInt(1);
                            bundle2.writeToParcel(parcelObtain, 0);
                        } else {
                            parcelObtain.writeInt(0);
                        }
                        if (!aVar3.f9232e.transact(2, parcelObtain, null, 1)) {
                            int i11 = e7.b.f9233e;
                            break;
                        }
                        return;
                    } finally {
                        parcelObtain.recycle();
                    }
                } catch (RemoteException | IllegalStateException | InterruptedException | TimeoutException e3) {
                    aVar2.b(String.format("Exception occurred while trying to log metric = [%s]", bundle), e3);
                    return;
                }
            case 2:
                cg.b bVar = (cg.b) obj2;
                ComponentName componentName = (ComponentName) obj;
                k.m(bVar, "this$0");
                k.m(componentName, "$widgetComponentName");
                Bundle bundle3 = new Bundle();
                bundle3.putInt("smart_widget_id", i10);
                bundle3.putParcelable("widget_component_name", componentName);
                ((zf.b) bVar.f4603a).b(bundle3, "submit_raw_feedback_widget");
                return;
            case 3:
                EdgeScreenSettingsMainFragment edgeScreenSettingsMainFragment = (EdgeScreenSettingsMainFragment) obj2;
                int i12 = EdgeScreenSettingsMainFragment.S;
                if (edgeScreenSettingsMainFragment.b((String) obj) == null || (t2VarFindViewHolderForAdapterPosition2 = edgeScreenSettingsMainFragment.f3025i.findViewHolderForAdapterPosition(i10)) == null) {
                    return;
                }
                t2VarFindViewHolderForAdapterPosition2.itemView.performAccessibilityAction(64, null);
                return;
            default:
                HandleSettingFragment handleSettingFragment = (HandleSettingFragment) obj2;
                int i13 = HandleSettingFragment.P;
                if (handleSettingFragment.b((String) obj) == null || (t2VarFindViewHolderForAdapterPosition = handleSettingFragment.f3025i.findViewHolderForAdapterPosition(i10)) == null) {
                    return;
                }
                View view = t2VarFindViewHolderForAdapterPosition.itemView;
                if (view.getBackground() != null) {
                    view.getBackground().setHotspot(view.getWidth() / 2, view.getHeight() / 2);
                }
                view.setPressed(true);
                view.setPressed(false);
                return;
        }
    }

    public /* synthetic */ a(Object obj, int i6, Object obj2, int i10) {
        this.f22721e = i10;
        this.f22723i = obj;
        this.f22722h = i6;
        this.f22724j = obj2;
    }
}

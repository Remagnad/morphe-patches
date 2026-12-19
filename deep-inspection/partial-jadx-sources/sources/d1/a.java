package d1;

import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.provider.Settings;
import androidx.emoji2.text.s;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.core.repository.e;
import com.honeyspace.core.repository.w;
import com.honeyspace.core.repository.y;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgeScreenSettingsMain;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import ma.g1;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8259a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8260b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(LogTag logTag, int i6) {
        super(null);
        this.f8259a = i6;
        this.f8260b = logTag;
    }

    @Override // android.database.ContentObserver
    public final boolean deliverSelfNotifications() {
        switch (this.f8259a) {
            case 0:
                return true;
            default:
                return super.deliverSelfNotifications();
        }
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2) {
        Cursor cursor;
        wk.d dVar;
        int i6 = this.f8259a;
        Object obj = this.f8260b;
        switch (i6) {
            case 0:
                b bVar = (b) obj;
                if (bVar.f8262h && (cursor = bVar.f8263i) != null && !cursor.isClosed()) {
                    bVar.f8261e = bVar.f8263i.requery();
                    break;
                }
                break;
            case 1:
            default:
                super.onChange(z2);
                break;
            case 2:
                super.onChange(z2);
                e.a((e) obj);
                break;
            case 3:
                y yVar = (y) obj;
                LogTagBuildersKt.info(yVar, "game app hidden setting provider changed ");
                y.a(yVar);
                BuildersKt__Builders_commonKt.launch$default(yVar.f6181h, null, null, new w(yVar, null), 3, null);
                break;
            case 4:
                ApplistViewModel applistViewModel = (ApplistViewModel) obj;
                LogTagBuildersKt.info(applistViewModel, "Discover Value is Change " + z2);
                applistViewModel.getClass();
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new g1(applistViewModel, null), 3, null);
                break;
            case 5:
                super.onChange(z2);
                EdgeScreenSettingsMain edgeScreenSettingsMain = (EdgeScreenSettingsMain) obj;
                boolean zI = zn.a.I(edgeScreenSettingsMain.getBaseContext());
                if (edgeScreenSettingsMain.f7868j.f878h.isChecked() != zI) {
                    edgeScreenSettingsMain.f7868j.setChecked(zI);
                }
                break;
            case 6:
                super.onChange(z2);
                wk.e eVar = (wk.e) obj;
                if ((Settings.Secure.getInt(eVar.f25076a.getContentResolver(), "user_setup_complete", 0) != 0) && (dVar = eVar.f25082g) != null) {
                    dVar.onUserSetupChanged(true);
                    break;
                }
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(Object obj, Handler handler, int i6) {
        super(handler);
        this.f8259a = i6;
        this.f8260b = obj;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(b bVar) {
        super(new Handler());
        this.f8259a = 0;
        this.f8260b = bVar;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2, Uri uri) {
        switch (this.f8259a) {
            case 1:
                ((s) this.f8260b).c();
                break;
            default:
                super.onChange(z2, uri);
                break;
        }
    }
}

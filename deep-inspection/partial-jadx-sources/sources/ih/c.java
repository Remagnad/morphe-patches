package ih;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.plugins.WeatherData;
import com.honeyspace.ui.common.data.SharedDataConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f14539a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f14540b;

    public /* synthetic */ c(e eVar, int i6) {
        this.f14539a = i6;
        this.f14540b = eVar;
    }

    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) {
        int i6 = this.f14539a;
        e eVar = this.f14540b;
        switch (i6) {
            case 0:
                int i10 = e.f14548g;
                ch.c.c("e", "[" + str + "] GET_CLIENT_INFO , " + str);
                b bVar = (b) obj;
                boolean zIsSupportBackup = bVar.isSupportBackup(context);
                boolean zIsEnableBackup = bVar.isEnableBackup(context);
                String label = bVar.getLabel(context);
                String description = bVar.getDescription(context);
                Bundle bundle2 = new Bundle();
                bundle2.putBoolean("support_backup", zIsSupportBackup);
                bundle2.putString(FlagManager.EXTRA_NAME, str);
                bundle2.putBoolean("is_enable_backup", zIsEnableBackup);
                bundle2.putString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY, label);
                bundle2.putString(WeatherData.DESCRIPTION_KEY, description);
                StringBuilder sbM = i4.e.m("[", str, "] GET_CLIENT_INFO, ", str, ", ");
                sbM.append(label);
                ch.c.a("e", sbM.toString());
                return bundle2;
            case 1:
                Uri uri = Uri.parse(bundle.getString("observing_uri"));
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("file");
                eVar.f14551c = 0L;
                eVar.f14552d = 0L;
                eVar.f14553e = false;
                eVar.f14554f = false;
                new Thread(new d(this, obj, context, parcelFileDescriptor, str, uri, 0), android.support.v4.media.e.q("BACKUP_", str)).start();
                return null;
            case 2:
                Uri uri2 = Uri.parse(bundle.getString("observing_uri"));
                ParcelFileDescriptor parcelFileDescriptor2 = (ParcelFileDescriptor) bundle.getParcelable("file");
                eVar.f14551c = 0L;
                eVar.f14552d = 0L;
                eVar.f14553e = false;
                eVar.f14554f = false;
                new Thread(new d(this, obj, context, parcelFileDescriptor2, str, uri2, 1), android.support.v4.media.e.q("RESTORE_", str)).start();
                return null;
            default:
                int i11 = e.f14548g;
                StringBuilder sbT = android.support.v4.media.e.t("[", str, "] GET_STATUS: is_finished: ");
                sbT.append(eVar.f14553e);
                sbT.append(", is_success: ");
                sbT.append(eVar.f14554f);
                sbT.append(", proc: ");
                sbT.append(eVar.f14551c);
                sbT.append(", total: ");
                sbT.append(eVar.f14552d);
                ch.c.c("e", sbT.toString());
                Bundle bundle3 = new Bundle();
                bundle3.putBoolean("is_finished", eVar.f14553e);
                bundle3.putBoolean("is_success", eVar.f14554f);
                if (!eVar.f14553e) {
                    long j10 = eVar.f14552d;
                    bundle3.putInt("progress", (int) (j10 != 0 ? (eVar.f14551c * 100) / j10 : 0L));
                }
                return bundle3;
        }
    }
}

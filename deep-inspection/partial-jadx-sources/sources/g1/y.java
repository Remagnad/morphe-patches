package g1;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;
import android.view.Display;
import androidx.picker.controller.strategy.LimitedSelectStrategy;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsActivity;
import com.android.homescreen.settings.CoverMainSyncSettingsActivity;
import com.android.homescreen.settings.HomeScreenSettingsActivity;
import com.android.launcher3.LauncherProvider;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.core.repository.o2;
import com.honeyspace.dexservice.SecondaryLauncher;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.search.datamodel.provider.ApplicationProvider;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.common.SPayHandler;
import dagger.hilt.EntryPoints;
import f9.b2;
import j8.d1;
import java.io.File;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import u4.x0;

/* JADX INFO: loaded from: classes.dex */
public final class y extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11547e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f11548h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ y(int i6, Object obj) {
        super(0);
        this.f11547e = i6;
        this.f11548h = obj;
    }

    public final HoneySystemSource a() {
        int i6 = this.f11547e;
        Object obj = this.f11548h;
        switch (i6) {
            case 22:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((o2) obj).f6045e), SingletonEntryPoint.class)).getHoneySystemSource();
            default:
                Context context = ((ApplicationProvider) obj).getContext();
                gi.k.j(context);
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySystemSource();
        }
    }

    public final File b() {
        switch (this.f11547e) {
            case 0:
                File file = (File) ((k0) this.f11548h).f11498a.mo181invoke();
                String absolutePath = file.getAbsolutePath();
                synchronized (k0.f11497l) {
                    LinkedHashSet linkedHashSet = k0.f11496k;
                    if (!(!linkedHashSet.contains(absolutePath))) {
                        throw new IllegalStateException(("There are multiple DataStores active for the same file: " + file + ". You should either maintain your DataStore as a singleton or confirm that there is no two DataStore's active on the same file (by confirming that the scope is cancelled).").toString());
                    }
                    gi.k.l(absolutePath, "it");
                    linkedHashSet.add(absolutePath);
                }
                return file;
            default:
                File file2 = (File) ((um.a) this.f11548h).mo181invoke();
                gi.k.m(file2, "<this>");
                String name = file2.getName();
                gi.k.l(name, FlagManager.EXTRA_NAME);
                if (gi.k.d(dn.n.I0(name, ""), "preferences_pb")) {
                    return file2;
                }
                throw new IllegalStateException(("File extension for file: " + file2 + " does not match required extension for Preferences file: preferences_pb").toString());
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f11547e;
        Object obj = this.f11548h;
        switch (i6) {
            case 7:
                Intent intent = ((EasyModeWidgetSettingsActivity) obj).getIntent();
                return Integer.valueOf(intent != null ? intent.getIntExtra("appWidgetId", 0) : 0);
            default:
                u4.d dVar = (u4.d) obj;
                return Integer.valueOf(((u4.n) dVar.f23536s).f().getHoneyGroupData(HoneyType.HOTSEAT.getType(), dVar.f23639k).get(0).getId());
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        int i6 = this.f11547e;
        Object obj = this.f11548h;
        switch (i6) {
            case 23:
                return ((q8.k) obj).f20830e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
            default:
                return ((v8.i0) obj).f24300e.getSharedPreferences("com.sec.android.app.launcher.prefs.IconCache", 0);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        l3.f fVar;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11547e;
        Object obj = null;
        Object obj2 = this.f11548h;
        switch (i6) {
            case 0:
                return b();
            case 1:
                return b();
            case 2:
                return new b2.d(((LimitedSelectStrategy) obj2).getItemLimitedSize());
            case 3:
                List<n2.d> listA = ((l2.e) obj2).f16680a.a(0);
                HashMap map = new HashMap();
                for (n2.d dVar : listA) {
                    map.put(dVar.f(), dVar.getLabel());
                }
                return map;
            case 4:
                return ((k.d) obj2).d();
            case 5:
                l3.g gVar = (l3.g) obj2;
                int i10 = 20;
                if (gVar.f16704h != null && gVar.f16706j) {
                    Context context = gVar.f16703e;
                    gi.k.m(context, "context");
                    File noBackupFilesDir = context.getNoBackupFilesDir();
                    gi.k.l(noBackupFilesDir, "context.noBackupFilesDir");
                    fVar = new l3.f(gVar.f16703e, new File(noBackupFilesDir, gVar.f16704h).getAbsolutePath(), new j4.c(i10, obj), gVar.f16705i, gVar.f16707k);
                } else {
                    fVar = new l3.f(gVar.f16703e, gVar.f16704h, new j4.c(i10, obj), gVar.f16705i, gVar.f16707k);
                }
                fVar.setWriteAheadLoggingEnabled(gVar.f16709m);
                return fVar;
            case 6:
                y3.m mVar = (y3.m) obj2;
                if (!(mVar.f25937c != null)) {
                    return y3.u.f25962c;
                }
                return y3.k.f25931a.a(mVar.f25936b);
            case 7:
                return mo181invoke();
            case 8:
                p4.m mVar2 = (p4.m) obj2;
                HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(mVar2.f19684a.getApplicationContext(), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
                Display display = mVar2.f19684a.getDisplay();
                return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getWhiteBgColorUpdater();
            case 9:
                return mo181invoke();
            case 10:
                int i11 = HomeScreenSettingsActivity.f4791s;
                return (SPayHandler) ((gl.q) ((q4.z) ((HomeScreenSettingsActivity) obj2).f4795p.getValue())).f12442x1.get();
            case 11:
                Context context2 = ((LauncherProvider) obj2).getContext();
                gi.k.j(context2);
                return (u4.n) ((gl.t) ((u4.o) EntryPoints.get(context2.getApplicationContext(), u4.o.class))).Y.get();
            case 12:
                return mo181invoke();
            case 13:
                x0 x0Var = (x0) obj2;
                return new GridOccupancy(x0Var.g(), x0Var.h());
            case 14:
            default:
                return mo181invoke();
            case 15:
                return mo181invoke();
            case 16:
                return ((i8.i) obj2).f14148k.getPreferenceDataSource();
            case 17:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((j8.h) obj2).f14973e), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            case 18:
                return mo181invoke();
            case 19:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((d1) obj2).f14913e), SingletonEntryPoint.class)).getSALoggingHelper();
            case 20:
                p8.w wVar = (p8.w) obj2;
                return new p8.m(wVar.f19902i, new p8.s(1, wVar), new p8.s(2, wVar));
            case 21:
                invoke();
                return nVar;
            case 22:
                return a();
            case 23:
                return mo181invoke();
            case 24:
                return mo181invoke();
            case 25:
                DisplayHelper displayHelper = ((SecondaryLauncher) obj2).displayHelper;
                if (displayHelper != null) {
                    return displayHelper.getClassicDexDisplay();
                }
                gi.k.Z("displayHelper");
                throw null;
            case 26:
                return f9.y.a((f9.y) obj2);
            case 27:
                invoke();
                return nVar;
            case 28:
                return a();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        int i6 = this.f11547e;
        Object obj = this.f11548h;
        switch (i6) {
            case 9:
                CoverMainSyncSettingsActivity coverMainSyncSettingsActivity = (CoverMainSyncSettingsActivity) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(coverMainSyncSettingsActivity), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeAppContext(coverMainSyncSettingsActivity));
            default:
                p9.d dVar = (p9.d) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(dVar.f19908a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(dVar.f19908a);
        }
    }

    public final void invoke() {
        Messenger messenger;
        int i6 = this.f11547e;
        Object obj = this.f11548h;
        switch (i6) {
            case 21:
                ((com.honeyspace.core.repository.y) obj).b(false);
                break;
            default:
                b2 b2Var = (b2) obj;
                android.support.v4.media.r rVar = b2Var.f10445g;
                Log.i(b2Var.f10442d, "disconnectMediaBrowser " + (rVar != null ? Boolean.valueOf(rVar.a()) : null));
                android.support.v4.media.r rVar2 = b2Var.f10445g;
                if (rVar2 != null && rVar2.a()) {
                    android.support.v4.media.h hVar = rVar2.f594a;
                    android.support.v4.media.n nVar = hVar.f573g;
                    if (nVar != null && (messenger = hVar.f574h) != null) {
                        try {
                            nVar.s(7, null, messenger);
                        } catch (RemoteException unused) {
                            Log.i("MediaBrowserCompat", "Remote error unregistering client messenger.");
                        }
                    }
                    hVar.f568b.disconnect();
                    break;
                }
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GlobalSettingsDataSource mo181invoke() {
        int i6 = this.f11547e;
        Object obj = this.f11548h;
        switch (i6) {
            case 15:
                return ((SingletonEntryPoint) EntryPoints.get(((i8.g) obj).f14127e, SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((j8.t) obj).f15088e), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
        }
    }
}

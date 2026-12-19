package j9;

import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import com.honeyspace.search.datamodel.provider.SearchBackupAndRestoreProvider;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.android.lib.episode.Scene;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SearchBackupAndRestoreProvider f15150e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Bundle f15151h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(SearchBackupAndRestoreProvider searchBackupAndRestoreProvider, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f15150e = searchBackupAndRestoreProvider;
        this.f15151h = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f15150e, this.f15151h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00af  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = SearchBackupAndRestoreProvider.f6287j;
        SearchBackupAndRestoreProvider searchBackupAndRestoreProvider = this.f15150e;
        searchBackupAndRestoreProvider.getClass();
        ArrayList arrayList = new ArrayList();
        Iterator it = ((ArrayList) searchBackupAndRestoreProvider.getKeySet()).iterator();
        while (true) {
            Scene sceneBuild = null;
            if (!it.hasNext()) {
                searchBackupAndRestoreProvider.setValues(null, arrayList);
                Context context = searchBackupAndRestoreProvider.getContext();
                if (context != null) {
                    context.getPackageManager().setComponentEnabledSetting(ComponentName.createRelative("com.samsung.android.app.galaxyfinder", "com.samsung.android.app.galaxyfinder.provider.FinderBackupProvider"), 2, 1);
                }
                Context context2 = searchBackupAndRestoreProvider.getContext();
                if (context2 != null) {
                    context2.getPackageManager().setComponentEnabledSetting(ComponentName.createRelative(WidgetSearchProvider.LAUNCHER_PACKAGE, "com.honeyspace.search.datamodel.provider.SearchBackupReceiver"), 2, 1);
                }
                return n.f17980a;
            }
            String str = (String) it.next();
            Bundle bundle = this.f15151h;
            if (bundle.containsKey(str)) {
                switch (str.hashCode()) {
                    case -1895336910:
                        if (str.equals("/Finder/Settings/ShowDownloadsAndScreenshots")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(1, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case -1643174440:
                        if (str.equals("/Finder/Settings/ShowSearchSuggestions")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(1, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case -1198553429:
                        if (str.equals("/Finder/Settings/ShowHiddenApps")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(0, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case -661365470:
                        if (str.equals("/Finder/Settings/ShowAppOptionsSearches")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(1, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case 197450813:
                        if (str.equals("/Finder/Settings/ShowSettingsSuggestions")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(1, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case 321875965:
                        if (str.equals("/Finder/Settings/ShowSearchHistory")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(1, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case 998778470:
                        if (str.equals("/Finder/Settings/ShowSuggestedApps")) {
                            sceneBuild = SearchBackupAndRestoreProvider.b(1, str, bundle.getBoolean(str)).build();
                        }
                        break;
                    case 1826515721:
                        if (str.equals("/Finder/Settings/ManageApps")) {
                            Scene.Builder builder = new Scene.Builder(str);
                            String string = bundle.getString(str);
                            if (string != null) {
                                if (string.length() > 0) {
                                    builder.setValue(string);
                                }
                            }
                            sceneBuild = builder.build();
                        }
                        break;
                }
                if (sceneBuild != null) {
                    arrayList.add(sceneBuild);
                }
            }
        }
    }
}

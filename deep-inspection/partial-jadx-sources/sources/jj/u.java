package jj;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15700e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15700e = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f15700e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u uVar = (u) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        uVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        pi.c cVar = pi.c.f20382e;
        AppsEdgeViewModel appsEdgeViewModel = this.f15700e;
        Context context = appsEdgeViewModel.f7767e;
        List<AppsEdgeItem> list = (List) appsEdgeViewModel.J.getValue();
        SettingsKey settingsKey = ki.a.f16547h;
        GlobalSettingsDataSource globalSettingsDataSource = appsEdgeViewModel.f7769i;
        Object value = globalSettingsDataSource.get(settingsKey).getValue();
        gi.k.j(value);
        int iIntValue = ((Number) value).intValue();
        Object value2 = globalSettingsDataSource.get(ki.a.f16546g).getValue();
        gi.k.j(value2);
        int iIntValue2 = ((Number) value2).intValue();
        Object value3 = globalSettingsDataSource.get(ki.a.f16545f).getValue();
        gi.k.j(value3);
        int iIntValue3 = ((Number) value3).intValue();
        gi.k.m(context, "context");
        gi.k.m(list, "list");
        boolean z2 = false;
        SharedPreferences sharedPreferences = context.getSharedPreferences("shared_preference", 0);
        long j10 = sharedPreferences.getLong("last_time", -1L);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - j10 > 259200000) {
            sharedPreferences.edit().putLong("last_time", jCurrentTimeMillis).apply();
            z2 = true;
        }
        if (z2) {
            StringBuilder sb2 = new StringBuilder();
            long j11 = 0;
            long j12 = 0;
            for (AppsEdgeItem appsEdgeItem : list) {
                IconItem item = appsEdgeItem.getItem();
                if (item instanceof AppItem) {
                    IconItem item2 = appsEdgeItem.getItem();
                    gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    sb2.append(((AppItem) item2).getComponent().getComponentName().getPackageName());
                } else if (item instanceof FolderItem) {
                    IconItem item3 = appsEdgeItem.getItem();
                    gi.k.k(item3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                    Iterator<Map.Entry<IconItem, Integer>> it = ((FolderItem) item3).getChildren().entrySet().iterator();
                    while (it.hasNext()) {
                        IconItem key = it.next().getKey();
                        if (key instanceof AppItem) {
                            sb2.append(((AppItem) key).getComponent().getComponentName().getPackageName());
                            sb2.append(";");
                        } else if (key instanceof PairAppsItem) {
                            sb2.append(pi.c.b(((PairAppsItem) key).getData()));
                            sb2.append(";");
                        }
                    }
                    j11++;
                } else if (item instanceof PairAppsItem) {
                    IconItem item4 = appsEdgeItem.getItem();
                    gi.k.k(item4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
                    sb2.append(pi.c.b(((PairAppsItem) item4).getData()));
                    j12++;
                }
                sb2.append("/");
            }
            SharedPreferences.Editor shardPreferenceEditor = SALoggingUtils.INSTANCE.getShardPreferenceEditor(context, "apps_edge_sa_status_pref");
            shardPreferenceEditor.putLong("EG_2032", list.size());
            shardPreferenceEditor.putLong("EG_2034", j11);
            shardPreferenceEditor.putLong("EG_2035", j12);
            shardPreferenceEditor.putString("EG_2033", sb2.toString());
            shardPreferenceEditor.putInt("EG_2037", iIntValue2);
            shardPreferenceEditor.putInt("EG_2038", iIntValue);
            shardPreferenceEditor.putInt("EG_2040", iIntValue3);
            shardPreferenceEditor.apply();
            long size = list.size();
            StringBuilder sb3 = new StringBuilder("AppsEdge SA Status Logging Data: (ID=EG_2032, value=");
            sb3.append(size);
            sb3.append(") (ID=EG_2034, value=");
            sb3.append(j11);
            sb3.append(") (ID=EG_2035, value=");
            sb3.append(j12);
            sb3.append(") (ID=EG_2037, value=");
            i4.e.u(sb3, iIntValue2, ") (ID=EG_2038, value=", iIntValue, ") (ID=EG_2040, value=");
            sb3.append(iIntValue3);
            sb3.append(") (ID=EG_2033, value=");
            sb3.append((Object) sb2);
            sb3.append(") ");
            String string = sb3.toString();
            if (hi.a.O0()) {
                LogTagBuildersKt.info(cVar, "status log : " + string);
            }
        }
        return mm.n.f17980a;
    }
}
